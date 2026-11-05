.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ModelWeapData__constructor:near
extern ModelWeapData__destructor:near
extern _atexit:near
extern weaponModels:byte
public modelinfo_cpp
.text segment byte public use32 'CODE'
modelinfo_cpp:
mov ecx, offset weaponModels
call near ptr ModelWeapData__constructor
push offset ModelWeapData__destructor
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
