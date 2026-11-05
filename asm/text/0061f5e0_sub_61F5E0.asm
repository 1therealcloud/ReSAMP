.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_61F5E0
public loc_61f5f6
public loc_61f614
public loc_61f61f
public loc_61f63b
public loc_61f656
.text segment byte public use32 'CODE'
_sub_61F5E0:
mov al, byte ptr [esp + 4]
push esi
mov esi, ecx
cmp al, byte ptr [esi + 02Eh]
je short loc_61f5f6
mov byte ptr [esi + 02Eh], al
mov dword ptr [esi + 034h], 0
loc_61f5f6:
push ebx
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
je short loc_61f61f
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
push edi
lea edi, [esi + 0Ch]
je short loc_61f614
cmp ecx, ebx
je short loc_61f614
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_61f614:
push edi
mov ecx, ebx
mov dword ptr [edi], ebx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop edi
loc_61f61f:
mov eax, dword ptr [esp + 014h]
test eax, eax
pop ebx
je short loc_61f63b
mov edx, dword ptr [eax]
lea ecx, [esi + 010h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_61f63b:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_61f656
mov ecx, dword ptr [eax]
add esi, 01Ch
mov dword ptr [esi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 8], eax
loc_61f656:
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
