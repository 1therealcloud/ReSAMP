.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c14SetTilesStatusEiiiiih:near
public sub_5917c0
public loc_5917ff
public loc_591845
public loc_59188c
public loc_5918d5
.text segment byte public use32 'CODE'
sub_5917c0:
mov eax, dword ptr [esp + 4]
cmp eax, 1
push ebx
push ebp
push esi
push edi
mov esi, ecx
jne short loc_5917ff
mov edi, dword ptr [esp + 020h]
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
push edi
push ebx
push eax
push ebp
push 0
push 0
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
push edi
push ebx
push ebp
push 1
push 0
push 0
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
pop edi
pop esi
pop ebp
pop ebx
ret 010h
loc_5917ff:
test eax, eax
jne short loc_591845
mov ebx, dword ptr [esp + 020h]
mov eax, dword ptr [esi + 014h]
mov ebp, dword ptr [esp + 01Ch]
movzx ecx, byte ptr [eax + 3]
mov edi, dword ptr [esp + 018h]
push ebx
push ebp
push 1
push edi
dec ecx
push ecx
push 0
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov edx, dword ptr [esi + 014h]
movzx eax, byte ptr [edx + 3]
push ebx
push ebp
push edi
push 1
sub eax, edi
push eax
push 0
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
pop edi
pop esi
pop ebp
pop ebx
ret 010h
loc_591845:
cmp eax, 2
jne short loc_59188c
mov ebx, dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi + 014h]
movzx edx, byte ptr [ecx + 2]
mov edi, dword ptr [esp + 018h]
push ebx
push ebp
push 1
push edi
push 0
sub edx, edi
push edx
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov eax, dword ptr [esi + 014h]
movzx ecx, byte ptr [eax + 2]
push ebx
push ebp
push edi
push 1
dec ecx
push 0
push ecx
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
pop edi
pop esi
pop ebp
pop ebx
ret 010h
loc_59188c:
cmp eax, 3
jne short loc_5918d5
mov eax, dword ptr [esi + 014h]
mov ebx, dword ptr [esp + 020h]
movzx edx, byte ptr [eax + 3]
mov ebp, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 018h]
movzx eax, byte ptr [eax + 2]
push ebx
push ebp
push 1
push edi
dec edx
push edx
sub eax, edi
push eax
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov eax, dword ptr [esi + 014h]
movzx ecx, byte ptr [eax + 3]
movzx edx, byte ptr [eax + 2]
push ebx
push ebp
push edi
sub ecx, edi
push 1
push ecx
dec edx
push edx
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
loc_5918d5:
pop edi
pop esi
pop ebp
pop ebx
ret 010h
db 090h,090h,090h,090h
.text ends
end
