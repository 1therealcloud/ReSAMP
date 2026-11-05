.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_61f810
public loc_61f820
public loc_61f83e
public loc_61f85c
public loc_61f866
public loc_61f867
public loc_61f883
.text segment byte public use32 'CODE'
sub_61f810:
push edi
mov edi, ecx
mov al, byte ptr [edi + 8]
test al, al
je short loc_61f820
mov al, 1
pop edi
ret 0Ch
loc_61f820:
mov al, byte ptr [esp + 8]
test al, al
je short loc_61f83e
mov al, byte ptr [edi + 0Ah]
test al, al
jne short loc_61f83e
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [edi + 020h]
mov dword ptr [edi + 020h], eax
mov byte ptr [edi + 0Ah], 1
loc_61f83e:
push ebx
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
je short loc_61f867
mov ecx, dword ptr [edi + 010h]
cmp ebx, ecx
push esi
lea esi, [edi + 010h]
je short loc_61f866
test ecx, ecx
je short loc_61f85c
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_61f85c:
push esi
mov ecx, ebx
mov dword ptr [esi], ebx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_61f866:
pop esi
loc_61f867:
mov eax, dword ptr [esp + 014h]
test eax, eax
pop ebx
je short loc_61f883
mov ecx, dword ptr [eax]
add edi, 014h
mov dword ptr [edi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [edi + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [edi + 8], eax
loc_61f883:
xor al, al
pop edi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
