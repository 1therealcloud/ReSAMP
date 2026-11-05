.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern ___crtLCMapStringA:near
extern ___updatetlocinfo:near
extern __chkstk:near
extern __getptd:near
extern __try:near
extern _free:near
extern _malloc:near
extern _strcpy_0:near
extern sub_8338f9:near
extern unk_88df08:byte
extern unk_8e2f14:byte
public sub_836c58
public loc_836c86
public loc_836c9a
public loc_836cab
public loc_836cb5
public loc_836d0d
public loc_836d27
public loc_836d54
public loc_836d60
public loc_836d63
.text segment byte public use32 'CODE'
sub_836c58:
push 018h
push offset unk_88df08
call near ptr __try
xor ebx, ebx
mov dword ptr [ebp - 01Ch], ebx
call near ptr __getptd
mov esi, dword ptr [eax + 064h]
mov dword ptr [ebp - 020h], esi
cmp esi, dword ptr ds:[unk_8e2f14]
je short loc_836c86
call near ptr ___updatetlocinfo
mov esi, eax
mov dword ptr [ebp - 020h], esi
loc_836c86:
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
jne short loc_836cb5
mov eax, dword ptr [ebp + 8]
mov edx, eax
cmp byte ptr [eax], bl
je near ptr loc_836d63
loc_836c9a:
mov cl, byte ptr [edx]
cmp cl, 041h
jl short loc_836cab
cmp cl, 05Ah
jg short loc_836cab
add cl, 020h
mov byte ptr [edx], cl
loc_836cab:
inc edx
cmp byte ptr [edx], bl
jne short loc_836c9a
jmp near ptr loc_836d63
loc_836cb5:
push 1
push dword ptr [esi + 4]
push ebx
push ebx
push -1
push dword ptr [ebp + 8]
push 0100h
push eax
call near ptr ___crtLCMapStringA
add esp, 020h
mov dword ptr [ebp - 024h], eax
cmp eax, ebx
je near ptr loc_836d60
mov dword ptr [ebp - 4], ebx
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov edi, esp
mov dword ptr [ebp - 028h], edi
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_836d0d
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor ebx, ebx
xor edi, edi
or dword ptr [ebp - 4], 0FFFFFFFFh
mov esi, dword ptr [ebp - 020h]
loc_836d0d:
cmp edi, ebx
jne short loc_836d27
push dword ptr [ebp - 024h]
call near ptr _malloc
pop ecx
mov edi, eax
mov dword ptr [ebp - 01Ch], 1
cmp edi, ebx
je short loc_836d54
loc_836d27:
push 1
push dword ptr [esi + 4]
push dword ptr [ebp - 024h]
push edi
push -1
push dword ptr [ebp + 8]
push 0100h
push dword ptr [esi + 014h]
call near ptr ___crtLCMapStringA
add esp, 020h
test eax, eax
je short loc_836d54
push edi
push dword ptr [ebp + 8]
call near ptr _strcpy_0
pop ecx
pop ecx
loc_836d54:
cmp dword ptr [ebp - 01Ch], ebx
je short loc_836d60
push edi
call near ptr _free
pop ecx
loc_836d60:
mov eax, dword ptr [ebp + 8]
loc_836d63:
lea esp, [ebp - 034h]
call near ptr __SEH_epilog
ret
.text ends
end
