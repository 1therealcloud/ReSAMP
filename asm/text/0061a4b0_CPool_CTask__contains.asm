.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools12ms_pTaskPoolE:byte
public _CPool_CTask__contains
public loc_61a4d0
public loc_61a4e9
public loc_61a4ed
public loc_61a4f3
.text segment byte public use32 'CODE'
_CPool_CTask__contains:
push ebx
push esi
mov esi, dword ptr ds:[_ZN6CPools12ms_pTaskPoolE]
mov eax, dword ptr [esi + 8]
test eax, eax
push edi
je short loc_61a4ed
mov edi, dword ptr [esi + 4]
mov ebx, dword ptr [esp + 010h]
mov edx, eax
shl edx, 7
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_61a4d0:
mov cl, byte ptr [edi + eax*1 - 1]
dec eax
sub edx, 080h
test cl, cl
js short loc_61a4e9
mov ecx, dword ptr [esi]
add ecx, edx
je short loc_61a4e9
cmp ecx, ebx
je short loc_61a4f3
loc_61a4e9:
test eax, eax
jne short loc_61a4d0
loc_61a4ed:
pop edi
pop esi
xor al, al
pop ebx
ret
loc_61a4f3:
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
