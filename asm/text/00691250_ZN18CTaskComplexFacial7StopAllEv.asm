.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN18CTaskComplexFacial7StopAllEv
public loc_691266
.text segment byte public use32 'CODE'
_ZN18CTaskComplexFacial7StopAllEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 012Fh
jne short loc_691266
mov byte ptr [esi + 0Eh], 1
loc_691266:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
