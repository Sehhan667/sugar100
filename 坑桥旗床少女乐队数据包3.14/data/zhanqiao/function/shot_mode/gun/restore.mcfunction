$data modify storage zhanqiao:guns item set from storage zhanqiao:guns weapons.w$(id)
data modify storage zhanqiao:guns item.command set value "item replace entity @s weapon.mainhand with"
function zhanqiao:shot_mode/gun/item with storage zhanqiao:guns item
