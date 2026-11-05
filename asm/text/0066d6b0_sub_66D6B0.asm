.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_66D6B0
public loc_66d6c1
.text segment byte public use32 'CODE'
_sub_66D6B0:
mov eax, ecx
push esi
mov dword ptr [eax], 0
lea edx, [eax + 4]
mov esi, 8
loc_66d6c1:
mov word ptr [edx], 0FFFFh
add edx, 4
dec esi
jne short loc_66d6c1
pop esi
ret
db 090h,090h
.text ends
end
