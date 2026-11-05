.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV14CEntityScanner:byte
public _sub_5FF990
.text segment byte public use32 'CODE'
_sub_5FF990:
mov edx, ecx
push edi
mov dword ptr [edx], offset _ZTV14CEntityScanner
xor eax, eax
mov dword ptr [edx + 4], 0
mov dword ptr [edx + 8], 0
lea edi, [edx + 0Ch]
mov ecx, 010h
rep stosd
mov dword ptr [edx + 04Ch], eax
mov dword ptr [edx + 8], 010h
mov eax, edx
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
