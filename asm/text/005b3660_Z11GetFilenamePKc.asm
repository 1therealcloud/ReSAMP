.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _strrchr:near
public _Z11GetFilenamePKc
public loc_5b3677
.text segment byte public use32 'CODE'
_Z11GetFilenamePKc:
push esi
mov esi, dword ptr [esp + 8]
push 05Ch
push esi
call near ptr _strrchr
add esp, 8
test eax, eax
je short loc_5b3677
inc eax
pop esi
ret
loc_5b3677:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
