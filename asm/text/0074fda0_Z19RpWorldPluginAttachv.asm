.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _WorldClose:near
extern _WorldOpen:near
extern _Z11_rpMeshOpenPvii:near
extern _Z12_rpClumpOpenPvii:near
extern _Z12_rpLightOpenPvii:near
extern _Z12_rpMeshClosePvii:near
extern _Z13_rpClumpClosePvii:near
extern _Z13_rpLightClosePvii:near
extern _Z13_rpSectorOpenPvii:near
extern _Z14_rpSectorClosePvii:near
extern _Z15_rpGeometryOpenPvii:near
extern _Z15_rpMaterialOpenPvii:near
extern _Z16_rpGeometryClosePvii:near
extern _Z16_rpMaterialClosePvii:near
extern _Z18_rpBinaryWorldOpenPvii:near
extern _Z19_rpBinaryWorldClosePvii:near
extern _Z22RwEngineRegisterPluginijPFPvS_iiES1_:near
extern _Z26_rpClumpRegisterExtensionsv:near
extern _Z26_rxWorldDevicePluginAttachv:near
extern _Z29_rpWorldObjRegisterExtensionsv:near
public _Z19RpWorldPluginAttachv
public loc_74fe6d
public loc_74fe77
public loc_74fe81
.text segment byte public use32 'CODE'
_Z19RpWorldPluginAttachv:
push esi
push offset _Z16_rpMaterialClosePvii
push offset _Z15_rpMaterialOpenPvii
push 0501h
push 4
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
push offset _Z12_rpMeshClosePvii
push offset _Z11_rpMeshOpenPvii
push 0502h
push 030h
mov esi, eax
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
push offset _Z16_rpGeometryClosePvii
push offset _Z15_rpGeometryOpenPvii
push 0503h
push 4
or esi, eax
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
push offset _Z13_rpClumpClosePvii
push offset _Z12_rpClumpOpenPvii
push 0504h
push 8
or esi, eax
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
add esp, 040h
or esi, eax
push offset _Z13_rpLightClosePvii
push offset _Z12_rpLightOpenPvii
push 0505h
push 4
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
push offset _Z14_rpSectorClosePvii
push offset _Z13_rpSectorOpenPvii
push 050Ah
push 0
or esi, eax
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
push offset _WorldClose
push offset _WorldOpen
push 0507h
push 0Ch
or esi, eax
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
push offset _Z19_rpBinaryWorldClosePvii
push offset _Z18_rpBinaryWorldOpenPvii
push 050Bh
push 0
or esi, eax
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
add esp, 040h
or eax, esi
pop esi
jge short loc_74fe6d
xor eax, eax
ret
loc_74fe6d:
call near ptr _Z29_rpWorldObjRegisterExtensionsv
test eax, eax
jne short loc_74fe77
ret
loc_74fe77:
call near ptr _Z26_rpClumpRegisterExtensionsv
test eax, eax
jne short loc_74fe81
ret
loc_74fe81:
call near ptr _Z26_rxWorldDevicePluginAttachv
neg eax
sbb eax, eax
neg eax
ret
db 090h,090h,090h
.text ends
end
