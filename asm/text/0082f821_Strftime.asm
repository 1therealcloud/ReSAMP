.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___updatetlocinfo:near
extern __getptd:near
extern sub_82f77d:near
extern unk_8e2f14:byte
public __Strftime
public loc_82f839
.text segment byte public use32 'CODE'
__Strftime:
push ebp
mov ebp, esp
call near ptr __getptd
mov eax, dword ptr [eax + 064h]
cmp eax, dword ptr ds:[unk_8e2f14]
je short loc_82f839
call near ptr ___updatetlocinfo
loc_82f839:
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
push eax
call near ptr sub_82f77d
add esp, 018h
pop ebp
ret
.text ends
end
