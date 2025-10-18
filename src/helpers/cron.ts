import * as cron from 'node-cron';
import User from '../models/user.model';

const user = new User()
class CronService {
    constructor() {
        console.log("cron initiated==>")
        this.scheduleEveryThirtySeconds();
        this.scheduleFiftyThirtySeconds();

    }





    private scheduleEveryThirtySeconds() {
        cron.schedule('*/30 * * * * *', this.everyThirtySecondsTask);
    }


    private scheduleFiftyThirtySeconds() {
        cron.schedule('*/59 * * * * *', this.every50SecondsTask);
    }


    private every50SecondsTask() {
        console.log('Task running every 30 seconds, check pending deposits');
        user.requestKYBCheck()
        user.getUserKYCStatus()

    }


    private everyThirtySecondsTask() {
        console.log('Task running every 30 seconds, check pending deposits');
        user.getApplicantKYBStatus()

    }
}

export default CronService;
