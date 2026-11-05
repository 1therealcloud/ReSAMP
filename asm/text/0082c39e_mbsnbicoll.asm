.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern sub_83312f:near
extern sub_834b8a:near
extern unk_c9c084:byte
public __mbsnbicoll
public loc_82c3b6
public loc_82c3c0
public loc_82c3e7
.text segment byte public use32 'CODE'
__mbsnbicoll:
push ebp
mov ebp, esp
call near ptr __getptd
mov eax, dword ptr [eax + 060h]
cmp eax, dword ptr ds:[unk_c9c084]
je short loc_82c3b6
call near ptr sub_83312f
loc_82c3b6:
cmp dword ptr [ebp + 010h], 0
jne short loc_82c3c0
xor eax, eax
pop ebp
ret
loc_82c3c0:
push dword ptr [eax + 4]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 8]
push 1
push dword ptr [eax + 0Ch]
call near ptr sub_834b8a
add esp, 01Ch
test eax, eax
jne short loc_82c3e7
mov eax, 07FFFFFFFh
pop ebp
ret
loc_82c3e7:
add eax, -2
pop ebp
ret
.text ends
end
