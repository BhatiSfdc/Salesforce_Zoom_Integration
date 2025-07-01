public with sharing class ZoomMeetingService {
    @AuraEnabled
    public static string createZoomMeeting(string topic, string startTime, Integer duration){
        try {
            Map<String, Object> meetingDetails = new Map<String, Object>{
                'topic' => topic,
                'type' => 2,
                'start_time' => startTime,
                'duration' => duration,
                'timeZone' => 'Asia/Kolkata',
                'agenda' => topic,
                'settings' => new Map<String, Object>{
                    'host_video' => true,
                    'participant_video' => true,
                    'join_before_host' => true,
                    'mute_upon_entry' => true,
                    'waiting_room' => true
                }
            };
            HttpRequest req = new HttpRequest();
            req.setEndpoint('https://api.zoom.us/v2/users/me/meetings');
            req.setMethod('POST');
            req.setHeader('Authorization', 'Bearer eyJzdiI6IjAwMDAwMiIsImFsZyI6IkhTNTEyIiwidiI6IjIuMCIsImtpZCI6IjY3M2ZhNWY2LTAyZTktNDFkNS04Y2JiLWFhMTYxNDVjMTJmNCJ9.eyJhdWQiOiJodHRwczovL29hdXRoLnpvb20udXMiLCJ1aWQiOiJETW9JU2ZzSVNCZXVsWGNocjhKbm1RIiwidmVyIjoxMCwiYXVpZCI6ImQwOTVlMzQyZjQxYmUyMDIwMzc5ZDg3NmQ2MzFiODFlOGNkZTk1OTQ0ZDc2MWFlNmY0OTczMDAwMzNkMDNmOGIiLCJuYmYiOjE3Mzk5NjkxNDEsImNvZGUiOiJoV3Bjd1BhRVFJMjQyUjRMT0RFWEhRRmczV1RkNjJhbTQiLCJpc3MiOiJ6bTpjaWQ6OWJvd0pYXzhUcUcyczdobkNCdjNNUSIsImdubyI6MCwiZXhwIjoxNzM5OTcyNzQxLCJ0eXBlIjozLCJpYXQiOjE3Mzk5NjkxNDEsImFpZCI6ImpBNkdaOE1YUk11SlUzQjZaaXFaRlEifQ.dT9zxPwHM5R0LwpqUkS_oj5-VG5Am_zwzO9uWDnlEhyu5AgqLy0gfzx7ibdlLwBBQk_EyVk_x8h-K9TZU8DsOQ');
            req.setHeader('Content-Type', 'application/json');
            req.setBody(JSON.serialize(meetingDetails));

            Http http = new Http();
            HttpResponse response = http.send(req);

            if(response.getstatusCode() == 201){
                Map<String, Object> responseBody = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
                String joinUrl = (String) responseBody.get('join_url');
                return joinUrl;
            }
            else {
                System.debug('Error Response: ' + response.getBody());
                throw new AuraHandledException('Failed to schedule Zoom meeting. Error: ' + response.getBody());
            }
        } catch (Exception e) {
            System.debug('Exception occurred: ' + e.getMessage());
            throw new AuraHandledException('An error occurred while scheduling the Zoom meeting: '+ e.getMessage());
        }
    }
}