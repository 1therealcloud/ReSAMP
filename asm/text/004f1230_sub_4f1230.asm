.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__EnterCriticalSection@4:byte
extern __imp__LeaveCriticalSection@4:byte
public sub_4f1230
public loc_4f1253
.text segment byte public use32 'CODE'
sub_4f1230:
push esi
push edi
mov esi, ecx
lea edi, [esi + 038h]
push edi
call dword ptr ds:[__imp__EnterCriticalSection@4]
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 0Ch]
cmp eax, -2
jne short loc_4f1253
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 01Ch]
loc_4f1253:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 018h], eax
mov al, byte ptr [esp + 018h]
mov dword ptr [esi + 020h], ecx
mov cl, byte ptr [esp + 01Ch]
mov dword ptr [esi + 01Ch], edx
mov dl, byte ptr [esp + 020h]
push edi
mov byte ptr [esi + 024h], al
mov byte ptr [esi + 013h], cl
mov byte ptr [esi + 014h], dl
mov byte ptr [esi + 012h], 1
call dword ptr ds:[__imp__LeaveCriticalSection@4]
pop edi
pop esi
ret 018h
db 090h,090h,090h
.text ends
end
