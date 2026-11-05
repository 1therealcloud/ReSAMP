.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtInitCritSecAndSpinCount:near
extern __errno:near
extern __lock:near
extern __locktable:byte
extern __unlock:near
extern _free:near
extern _malloc:near
public __mtinitlocknum
public loc_82ad57
public loc_82ad66
public loc_82ad75
public loc_82ada4
public loc_82ada8
public loc_82adaf
public loc_82adba
public loc_82adbb
.text segment byte public use32 'CODE'
__mtinitlocknum:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 8]
lea esi, [esi*8 + __locktable]
cmp dword ptr [esi], 0
je short loc_82ad57
xor eax, eax
inc eax
jmp short loc_82adbb
loc_82ad57:
push edi
push 018h
call near ptr _malloc
mov edi, eax
test edi, edi
pop ecx
jne short loc_82ad75
loc_82ad66:
call near ptr __errno
mov dword ptr [eax], 0Ch
xor eax, eax
jmp short loc_82adba
loc_82ad75:
push 0Ah
call near ptr __lock
cmp dword ptr [esi], 0
pop ecx
jne short loc_82ada8
push 0FA0h
push edi
call near ptr ___crtInitCritSecAndSpinCount
test eax, eax
pop ecx
pop ecx
jne short loc_82ada4
push edi
call near ptr _free
push 0Ah
call near ptr __unlock
pop ecx
pop ecx
jmp short loc_82ad66
loc_82ada4:
mov dword ptr [esi], edi
jmp short loc_82adaf
loc_82ada8:
push edi
call near ptr _free
pop ecx
loc_82adaf:
push 0Ah
call near ptr __unlock
xor eax, eax
pop ecx
inc eax
loc_82adba:
pop edi
loc_82adbb:
pop esi
pop ebp
ret
.text ends
end
