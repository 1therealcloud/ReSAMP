.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN7CCamera7RestoreEv
public loc_50b994
public loc_50b9ab
public loc_50b9be
public loc_50b9cd
public loc_50b9f8
public loc_50ba1b
public loc_50ba24
public loc_50ba55
public loc_50ba70
public loc_50ba88
.text segment byte public use32 'CODE'
_ZN7CCamera7RestoreEv:
push ebx
xor ebx, ebx
push esi
mov esi, ecx
push edi
push ebx
push -1
mov byte ptr [esi + 02Bh], 1
mov byte ptr [esi + 02Ch], bl
mov word ptr [esi + 0C3Ch], 1
mov byte ptr [esi + 031h], bl
mov dword ptr [esi + 0C34h], 01Eh
mov dword ptr [esi + 0140h], ebx
mov byte ptr [esi + 033h], bl
mov byte ptr [esi + 050h], bl
mov dword ptr [esi + 0B0h], ebx
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [esi + 0958h]
add esp, 8
test eax, eax
lea edi, [esi + 0958h]
jne short loc_50b9ab
cmp ecx, ebx
mov word ptr [esi + 0C38h], 4
je short loc_50b994
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50b994:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov dword ptr [edi], ecx
jmp short loc_50b9cd
loc_50b9ab:
cmp ecx, ebx
mov word ptr [esi + 0C38h], 012h
je short loc_50b9be
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50b9be:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov dword ptr [edi], eax
mov ecx, eax
loc_50b9cd:
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov edx, dword ptr [ecx + _ZN6CWorld7PlayersE]
cmp dword ptr [edx + 0530h], 03Bh
jne short loc_50b9f8
mov word ptr [esi + 0C38h], 012h
loc_50b9f8:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov eax, dword ptr [ecx + 0530h]
cmp eax, 039h
je short loc_50ba1b
cmp eax, 035h
jne short loc_50ba24
loc_50ba1b:
mov word ptr [esi + 0C38h], 012h
loc_50ba24:
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov eax, dword ptr [edx + _ZN6CWorld7PlayersE]
cmp dword ptr [eax + 0530h], 03Dh
jne short loc_50ba70
mov ecx, dword ptr [edi]
cmp ecx, ebx
mov word ptr [esi + 0C38h], 4
je short loc_50ba55
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50ba55:
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov ecx, dword ptr [ecx + _ZN6CWorld7PlayersE]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50ba70:
mov ecx, dword ptr [esi + 095Ch]
cmp ecx, ebx
lea edi, [esi + 095Ch]
je short loc_50ba88
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], ebx
loc_50ba88:
pop edi
mov byte ptr [esi + 041h], bl
mov byte ptr [esi + 042h], bl
mov byte ptr [esi + 038h], bl
mov byte ptr [esi + 039h], bl
mov dword ptr [esi + 0164h], ebx
mov byte ptr [esi + 032h], 1
mov byte ptr [esi + 01Ch], 1
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
