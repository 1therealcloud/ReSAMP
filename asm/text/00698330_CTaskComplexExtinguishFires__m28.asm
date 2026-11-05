.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_46fe60:near
extern sub_697600:near
extern unk_86fc88:byte
public CTaskComplexExtinguishFires__m28
public loc_698372
public loc_698396
public loc_6983b8
.text segment byte public use32 'CODE'
CTaskComplexExtinguishFires__m28:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax + 010h]
cmp eax, 03FCh
jne short loc_698372
mov edi, dword ptr [esp + 0Ch]
push edi
mov ecx, esi
call near ptr sub_697600
cmp eax, dword ptr [esi + 0Ch]
je short loc_6983b8
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_6983b8
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 024h]
pop edi
pop esi
ret 4
loc_698372:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0387h
jne short loc_6983b8
mov eax, dword ptr [esp + 0Ch]
push eax
mov ecx, esi
call near ptr sub_697600
test eax, eax
jne short loc_698396
pop edi
pop esi
ret 4
loc_698396:
cmp dword ptr [esi + 0Ch], eax
je short loc_6983b8
mov dword ptr [esi + 0Ch], eax
mov ecx, dword ptr ds:[unk_86fc88]
push 0
push ecx
mov ecx, dword ptr [esi + 8]
push 03FC00000h
add eax, 4
push eax
call near ptr sub_46fe60
loc_6983b8:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
.text ends
end
