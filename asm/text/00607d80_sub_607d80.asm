.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_603a30:near
extern sub_607a90:near
extern unk_8d2358:byte
public sub_607d80
public loc_607da6
public loc_607db8
public loc_607e1b
public loc_607e1c
.text segment byte public use32 'CODE'
sub_607d80:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
mov dl, 1
jne short loc_607da6
mov eax, dword ptr ds:[unk_8d2358]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 4], eax
mov al, dl
test al, al
mov dword ptr [esi], ecx
mov byte ptr [esi + 8], dl
je short loc_607e1c
loc_607da6:
mov al, byte ptr [esi + 9]
test al, al
je short loc_607db8
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi], eax
mov byte ptr [esi + 9], 0
loc_607db8:
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
add eax, ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, eax
sbb al, al
inc al
test al, al
je short loc_607e1c
mov eax, dword ptr ds:[unk_8d2358]
push edi
mov edi, dword ptr [esp + 010h]
mov dword ptr [esi], ecx
push edi
mov ecx, esi
mov dword ptr [esi + 4], eax
mov byte ptr [esi + 8], dl
call near ptr sub_603a30
test al, al
je short loc_607e1b
mov eax, dword ptr [esp + 018h]
lea ecx, [esp + 010h]
push ecx
mov ecx, dword ptr [esp + 018h]
lea edx, [esp + 0Ch]
push edx
push eax
push ecx
push -1
push edi
mov ecx, esi
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr sub_607a90
loc_607e1b:
pop edi
loc_607e1c:
pop esi
pop ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
