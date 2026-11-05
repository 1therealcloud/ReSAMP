.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN20CObjectSaveStructure7ExtractEP7CObject:near
public _ZN7CObject4LoadEv
.text segment byte public use32 'CODE'
_ZN7CObject4LoadEv:
sub esp, 034h
push esi
lea eax, [esp + 4]
push 4
push eax
mov esi, ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ecx, [esp + 010h]
push 030h
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
push esi
lea ecx, [esp + 0Ch]
call near ptr _ZN20CObjectSaveStructure7ExtractEP7CObject
mov al, 1
pop esi
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
