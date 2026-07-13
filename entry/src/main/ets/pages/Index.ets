import { AppStorageV2 } from '@kit.ArkUI';
import { StartBuilder } from './Start';
import { LayoutBuilder } from './Layout';
import { PlayBuilder } from './Play';

@Entry
@Component
struct Index {
  pathStack: NavPathStack = AppStorageV2.connect(NavPathStack, 'navStack', () => new NavPathStack())!

  @Builder
  navMap(name: string) {
    if (name === 'Start') {
      StartBuilder()
    } else if (name === 'Layout') {
      LayoutBuilder()
    } else if (name === 'play') {
      PlayBuilder()
    }
  }

  build() {
    Navigation(this.pathStack) {

    }
    .navDestination(this.navMap)
    .onAppear(() => {
      this.pathStack.pushPathByName("Start", null, false);
    })
    .hideNavBar(true)
  }
}
