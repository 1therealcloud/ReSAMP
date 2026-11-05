.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectory11ReadDirFileEPKc:near
extern _ZN10CDirectory4InitEiPv:near
extern _playerImg:byte
extern _playerImgEntries:byte
extern aModelsPlayer_i:byte
public _ZN15CClothesBuilder15LoadCdDirectoryEv
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder15LoadCdDirectoryEv:
push offset _playerImgEntries
push 0226h
mov ecx, offset _playerImg
call near ptr _ZN10CDirectory4InitEiPv
push offset aModelsPlayer_i
mov ecx, offset _playerImg
call near ptr _ZN10CDirectory11ReadDirFileEPKc
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
