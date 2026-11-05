.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public _sub_730420
.text segment byte public use32 'CODE'
_sub_730420:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea eax, [edi*4]
push eax
mov esi, ecx
call near ptr _Znwj
add esp, 4
mov dword ptr [esi], edi
pop edi
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 4], 0
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
