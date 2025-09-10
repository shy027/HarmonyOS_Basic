import { UserInfo } from '../model/UserInfo';
import {DataWatchExample} from "../components/DataWatchExample"

@Entry
@Component
struct DataWatch {
  @Prop user: UserInfo = {
    id: 123,
    name: "张三",
    age: 34,
    avatar: $r('app.media.makoto'),
    email: 'zhangsan@qq.com',
    active: true
  }
  build() {
    Column(){
      DataWatchExample()
    }.padding(20)
  }
}