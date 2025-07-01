import { LightningElement, track } from 'lwc';
import createMeeting from '@salesforce/apex/ZoomMeetingService.createZoomMeeting';

export default class SalesforceToZoomMeeting extends LightningElement {

    @track topic;
    @track startTime;
    @track duration;
    @track meetingLink;

    handleChange(event){
        this[event.target.dataset.field]=event.target.value;
    }

    handleScheduleMeeting(){
        console.log('handleScheduleMeeting');
        console.log(this.topic, this.startTime, this.duration);
        createMeeting({topic:this.topic, startTime:this.startTime, duration:parseInt(this.duration)})
            .then((result =>{
                console.log(result);
                this.meetingLink = result;
            }))
            .catch((error)=>{
                console.error('Error while creating meeting', error);
            });
    }
}