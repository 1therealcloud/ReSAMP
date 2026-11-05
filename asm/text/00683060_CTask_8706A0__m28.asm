.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern dummy_5EFF50:near
public CTask_8706A0__m28
public loc_683070
public loc_68309a
public loc_6830bf
public loc_6830d1
public loc_6830fb
public loc_683113
.text segment byte public use32 'CODE'
CTask_8706A0__m28:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_683070
xor eax, eax
pop esi
ret 4
loc_683070:
mov al, byte ptr [esi + 01Ah]
test al, al
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
mov ebx, 1
je short loc_68309a
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push ebx
push ebp
call dword ptr [eax + 018h]
test al, al
je short loc_68309a
pop ebp
pop ebx
xor eax, eax
pop esi
ret 4
loc_68309a:
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + 047Ch]
push edi
push 04C2h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
mov edi, eax
test edi, edi
je short loc_6830d1
mov edx, dword ptr [edi + 014h]
cmp edx, dword ptr [esi + 014h]
jge short loc_6830bf
mov byte ptr [esi + 01Ah], bl
loc_6830bf:
mov al, byte ptr [edi + 01Ah]
test al, al
jne short loc_6830d1
mov al, byte ptr [esi + 0Ch]
cmp al, byte ptr [edi + 0Ch]
jne short loc_6830d1
mov byte ptr [esi + 01Ah], bl
loc_6830d1:
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_683113
mov ecx, ebp
call near ptr dummy_5EFF50
test al, al
jne short loc_683113
test edi, edi
je short loc_6830fb
mov al, byte ptr [edi + 01Ah]
test al, al
jne short loc_6830fb
mov al, byte ptr [edi + 0Ch]
test al, al
jne short loc_6830fb
mov byte ptr [esi + 01Ah], bl
mov byte ptr [edi + 01Ah], bl
loc_6830fb:
mov ecx, dword ptr [esi + 01Ch]
inc ecx
mov eax, ecx
cmp eax, 032h
mov dword ptr [esi + 01Ch], ecx
jle short loc_683113
test edi, edi
mov byte ptr [esi + 01Ah], bl
je short loc_683113
mov byte ptr [edi + 01Ah], bl
loc_683113:
mov eax, dword ptr [esi + 8]
pop edi
pop ebp
pop ebx
pop esi
ret 4
db 090h,090h,090h
.text ends
end
