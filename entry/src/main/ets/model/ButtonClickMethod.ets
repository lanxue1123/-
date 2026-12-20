import CommonConstants from '../ common/constants/CommonConstants';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { common, Want } from '@kit.AbilityKit';

/**
 * A method class for button click events.
 */
class ButtonClickMethod {
  /**
   * Navigate to the Index Page of SecondAbility.
   * @param context Context of EntryAbility.
   */
  toSecondAbilityIndex(context: common.UIAbilityContext) {
    let want: Want = {
      'deviceId': '',
      'bundleName': CommonConstants.BUNDLE_NAME,
      'abilityName': CommonConstants.SECOND_ABILITY_NAME,
      'moduleName': CommonConstants.SECOND_MODULE_NAME,
      'parameters': {
        src: context.resourceManager.getStringSync($r('app.string.return_message')),
        count: CommonConstants.NUM_VALUES[1]
      }
    };
    context.startAbility(want).then(() => {
      hilog.info(0x0000, CommonConstants.TAG, '%{public}s',
        `start second ability index page succeed with ${JSON.stringify(want)}`);
    }).catch((error: Error) => {
      hilog.error(0x0000, CommonConstants.TAG, '%{public}s', `start second ability index page failed with ${error}`);
    })
  }

  /**
   * Stop SecondAbility itself.
   * @param context Context of SecondAbility.
   */
  terminateSecondAbility(context: common.UIAbilityContext) {
    context.terminateSelf().then(() => {
      hilog.info(0x0000, CommonConstants.TAG, '%{public}s', 'terminate second ability self succeed');
    }).catch((error: Error) => {
      hilog.error(0x0000, CommonConstants.TAG, '%{public}s', `terminate second ability self failed with ${error}`);
    })
  }

  /**
   * Stop SecondAbility itself and return the result.
   * @param context Context of SecondAbility.
   */
  terminateSecondAbilityForResult(context: common.UIAbilityContext) {
    let abilityResult: common.AbilityResult = {
      resultCode: CommonConstants.RESULT_CODE,
      want: {
        'deviceId': '',
        'bundleName': CommonConstants.BUNDLE_NAME,
        'abilityName': CommonConstants.SECOND_ABILITY_NAME,
        'moduleName': CommonConstants.SECOND_MODULE_NAME,
        'parameters': {
          src: context.resourceManager.getStringSync($r('app.string.return_message')),
          count: CommonConstants.RESULT_NUM_VALUE
        }
      }
    };
    // Stop SecondAbility itself and return abilityResult to the startAbilityForResult interface caller
    context.terminateSelfWithResult(abilityResult).then(() => {
      hilog.info(0x0000, CommonConstants.TAG, '%{public}s',
        `terminate second ability self succeed with ${JSON.stringify(abilityResult)}`);
    }).catch((error: Error) => {
      hilog.error(0x0000, CommonConstants.TAG, '%{public}s', `terminate second ability self failed with ${error}`);
    })
  }
}

export default new ButtonClickMethod();
