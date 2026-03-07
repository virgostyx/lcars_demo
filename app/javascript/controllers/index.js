// app/javascript/controllers/index.js

import { LcarsModalController }       from "./lcars_modal_controller"
import { LcarsAlertController }       from "./lcars_alert_controller"
import { LcarsPanelController }       from "./lcars_panel_controller"
import { LcarsProgressController }    from "./lcars_progress_controller"
import { LcarsToggleController }      from "./lcars_toggle_controller"
import { LcarsDataReadoutController } from "./lcars_data_readout_controller"
import { LcarsRedAlertController }    from "./lcars_red_alert_controller"
import { LcarsToastController }       from "./lcars_toast_controller"

export function registerControllers(application) {
    application.register("lcars-modal",        LcarsModalController)
    application.register("lcars-alert",        LcarsAlertController)
    application.register("lcars-panel",        LcarsPanelController)
    application.register("lcars-progress",     LcarsProgressController)
    application.register("lcars-toggle",       LcarsToggleController)
    application.register("lcars-data-readout", LcarsDataReadoutController)
    application.register("lcars-red-alert",    LcarsRedAlertController)
    application.register("lcars-toast",        LcarsToastController)
}