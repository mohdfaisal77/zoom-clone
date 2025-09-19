import 'package:flutter/cupertino.dart';
import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';
import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';
import 'package:zoom_clone/auth/auth_methods.dart';
import 'package:zoom_clone/resources/firestore_methods.dart';

class JitsiMeetMethods {
final AuthMethods _authMethods=AuthMethods();
final FirestoreMethods _firestoreMethods=FirestoreMethods();
final _jitsiMeetPlugin = JitsiMeet();
List<String> participants = [];
  void createMeeting({required String roomName,required bool isAudioMuted,required bool isVideoMuted,String userName=''}) async{
try{
  String name;
  if(userName.isEmpty){
    name=_authMethods.user.displayName!;
  }else{
    name=userName;
  }


  var options = JitsiMeetConferenceOptions(
      room: roomName,
      configOverrides: {
        "startWithAudioMuted": isAudioMuted,
        "startWithVideoMuted": isVideoMuted,
      },
      featureFlags: {
        FeatureFlags.welcomePageEnabled: false,
        FeatureFlags.resolution: FeatureFlagVideoResolutions.resolution720p,
        FeatureFlags.audioMuteButtonEnabled: true,
        FeatureFlags.videoMuteEnabled: true,

      },
      userInfo: JitsiMeetUserInfo(
      displayName: name,
      email: _authMethods.user.email,
      avatar:
      _authMethods.user.photoURL
      ),

  );
  var listener = JitsiMeetEventListener(
    conferenceJoined: (url) {
      debugPrint("conferenceJoined: url: $url");
    },
    conferenceTerminated: (url, error) {
      debugPrint("conferenceTerminated: url: $url, error: $error");
    },
    conferenceWillJoin: (url) {
      debugPrint("conferenceWillJoin: url: $url");
    },
    participantJoined: (email, name, role, participantId) {
      debugPrint(
        "participantJoined: email: $email, name: $name, role: $role, "
            "participantId: $participantId",
      );
      participants.add(participantId!);
    },
    participantLeft: (participantId) {
      debugPrint("participantLeft: participantId: $participantId");
    },
    audioMutedChanged: (muted) {
      debugPrint("audioMutedChanged: isMuted: $muted");
    },
    videoMutedChanged: (muted) {
      debugPrint("videoMutedChanged: isMuted: $muted");
    },
    endpointTextMessageReceived: (senderId, message) {
      debugPrint(
          "endpointTextMessageReceived: senderId: $senderId, message: $message");
    },
    screenShareToggled: (participantId, sharing) {
      debugPrint(
        "screenShareToggled: participantId: $participantId, "
            "isSharing: $sharing",
      );
    },
    chatMessageReceived: (senderId, message, isPrivate, timestamp) {
      debugPrint(
        "chatMessageReceived: senderId: $senderId, message: $message, "
            "isPrivate: $isPrivate, timestamp: $timestamp",
      );
    },
    chatToggled: (isOpen) => debugPrint("chatToggled: isOpen: $isOpen"),
    participantsInfoRetrieved: (participantsInfo) {
      debugPrint(
          "participantsInfoRetrieved: participantsInfo: $participantsInfo, ");
    },
    readyToClose: () {
      debugPrint("readyToClose");
    },
  );
  _firestoreMethods.addToMeetingHistory(roomName);
  await _jitsiMeetPlugin.join(options, listener);
}catch(e){
debugPrint("Error : $e");
}
  }
}