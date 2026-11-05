.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE:byte
public _sub_5D8090
.text segment byte public use32 'CODE'
_sub_5D8090:
push esi
mov esi, dword ptr [esp + 8]
push edi
xor eax, eax
mov ecx, 3
mov edi, offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
repe cmpsd
pop edi
sete al
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
