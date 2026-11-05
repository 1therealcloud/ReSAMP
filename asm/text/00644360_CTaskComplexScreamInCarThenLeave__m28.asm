.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_642510:near
public CTaskComplexScreamInCarThenLeave__m28
public loc_644382
public loc_6443d4
public loc_644419
public loc_64442b
public loc_64445f
.text segment byte public use32 'CODE'
CTaskComplexScreamInCarThenLeave__m28:
push esi
mov esi, ecx
mov al, byte ptr [esi + 01Ch]
test al, al
push edi
je near ptr loc_64442b
mov al, byte ptr [esi + 01Dh]
test al, al
je short loc_644382
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 01Dh], 0
loc_644382:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 018h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
cmp edi, ecx
sbb al, al
inc al
test al, al
je near ptr loc_64442b
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02C5h
jne short loc_64442b
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_64442b
mov eax, dword ptr [ecx + 0460h]
test eax, eax
jne short loc_6443d4
mov eax, dword ptr [esp + 0Ch]
push eax
push 02C2h
mov ecx, esi
call near ptr sub_642510
pop edi
pop esi
ret 4
loc_6443d4:
mov edx, dword ptr [ecx]
push 0
call dword ptr [edx + 0E4h]
test al, al
mov edi, dword ptr [esp + 0Ch]
jne short loc_644419
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax + 0E8h]
test al, al
jne short loc_644419
mov esi, dword ptr [esi + 8]
push 0
push 0
push 0
push 03F800000h
push 0
push 015Bh
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
mov eax, esi
pop esi
ret 4
loc_644419:
push edi
push 02C2h
mov ecx, esi
call near ptr sub_642510
pop edi
pop esi
ret 4
loc_64442b:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02C5h
jne short loc_64445f
mov ecx, dword ptr [esp + 0Ch]
mov esi, dword ptr [esi + 8]
push 0
push 0
push 0
push 03F800000h
push 0
push 0E3h
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
mov eax, esi
pop esi
ret 4
loc_64445f:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
