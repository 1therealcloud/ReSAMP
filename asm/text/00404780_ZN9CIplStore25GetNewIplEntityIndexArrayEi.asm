.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znaj:near
extern _iplInstBlockNum:byte
extern _iplInstBlocks:byte
public _ZN9CIplStore25GetNewIplEntityIndexArrayEi
.text segment byte public use32 'CODE'
_ZN9CIplStore25GetNewIplEntityIndexArrayEi:
mov eax, dword ptr [esp + 4]
lea ecx, [eax*4]
push ecx
call near ptr _Znaj
mov ecx, dword ptr ds:[_iplInstBlockNum]
mov dword ptr [ecx*4 + _iplInstBlocks], eax
add esp, 4
inc ecx
mov dword ptr ds:[_iplInstBlockNum], ecx
lea eax, [ecx - 1]
ret
db 090h,090h,090h,090h
.text ends
end
