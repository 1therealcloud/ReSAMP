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
extern unk_b7cf28:byte
public _ZN7CCamera18RestoreWithJumpCutEv
public loc_50bb21
public loc_50bb38
public loc_50bb4b
public loc_50bb5a
public loc_50bb85
public loc_50bba8
public loc_50bbb1
public loc_50bbe2
public loc_50bbfd
public loc_50bc38
public loc_50bca6
public loc_50bccf
public loc_50bcf8
public loc_50bd13
.text segment byte public use32 'CODE'
_ZN7CCamera18RestoreWithJumpCutEv:
push ebx
xor ebx, ebx
push esi
mov esi, ecx
push edi
mov al, 1
push ebx
push -1
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 02Bh], al
mov byte ptr [esi + 02Ch], bl
mov word ptr [esi + 0C3Ch], 2
mov dword ptr [esi + 0B0h], ebx
mov dword ptr [esi + 0140h], ebx
mov byte ptr [esi + 033h], bl
mov byte ptr [esi + 031h], bl
mov dword ptr [esi + 0C34h], 01Eh
mov byte ptr [esi + 050h], bl
mov byte ptr [esi + 01Ch], al
mov byte ptr [esi + 041h], bl
mov byte ptr [esi + 042h], bl
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [esi + 0958h]
add esp, 8
test eax, eax
lea edi, [esi + 0958h]
jne short loc_50bb38
cmp ecx, ebx
mov word ptr [esi + 0C38h], 4
je short loc_50bb21
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50bb21:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov dword ptr [edi], ecx
jmp short loc_50bb5a
loc_50bb38:
cmp ecx, ebx
mov word ptr [esi + 0C38h], 012h
je short loc_50bb4b
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50bb4b:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov dword ptr [edi], eax
mov ecx, eax
loc_50bb5a:
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov edx, dword ptr [ecx + _ZN6CWorld7PlayersE]
cmp dword ptr [edx + 0530h], 03Bh
jne short loc_50bb85
mov word ptr [esi + 0C38h], 012h
loc_50bb85:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov eax, dword ptr [ecx + 0530h]
cmp eax, 039h
je short loc_50bba8
cmp eax, 035h
jne short loc_50bbb1
loc_50bba8:
mov word ptr [esi + 0C38h], 012h
loc_50bbb1:
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov eax, dword ptr [edx + _ZN6CWorld7PlayersE]
cmp dword ptr [eax + 0530h], 03Dh
jne short loc_50bbfd
mov ecx, dword ptr [edi]
cmp ecx, ebx
mov word ptr [esi + 0C38h], 4
je short loc_50bbe2
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50bbe2:
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov ecx, dword ptr [ecx + _ZN6CWorld7PlayersE]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50bbfd:
cmp byte ptr [esi + 043h], bl
je near ptr loc_50bd13
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
cmp eax, ebx
je near ptr loc_50bd13
mov edx, dword ptr ds:[unk_b7cf28]
cmp edx, ebx
je near ptr loc_50bd13
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_50bc38
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov edx, dword ptr ds:[unk_b7cf28]
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
loc_50bc38:
push ebp
mov ebp, dword ptr [eax + 046Ch]
mov ecx, 0100h
db 085h,0E9h ; test ecx, ebp
je near ptr loc_50bcf8
test dword ptr [edx + 046Ch], ecx
je near ptr loc_50bcf8
mov ecx, dword ptr [eax + 058Ch]
cmp ecx, ebx
je near ptr loc_50bcf8
mov eax, dword ptr [edx + 058Ch]
cmp eax, ebx
je near ptr loc_50bcf8
cmp ecx, eax
jne short loc_50bccf
cmp byte ptr [esi + 044h], bl
je short loc_50bca6
mov dx, word ptr [esi + 048h]
mov word ptr [esi + 0C38h], dx
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 058Ch]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop ebp
pop edi
mov byte ptr [esi + 038h], bl
mov byte ptr [esi + 039h], bl
pop esi
pop ebx
ret
loc_50bca6:
mov dx, word ptr [esi + 04Ah]
mov word ptr [esi + 0C38h], dx
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 058Ch]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop ebp
pop edi
mov byte ptr [esi + 038h], bl
mov byte ptr [esi + 039h], bl
pop esi
pop ebx
ret
loc_50bccf:
mov dx, word ptr [esi + 046h]
mov word ptr [esi + 0C38h], dx
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 058Ch]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop ebp
pop edi
mov byte ptr [esi + 038h], bl
mov byte ptr [esi + 039h], bl
pop esi
pop ebx
ret
loc_50bcf8:
mov dx, word ptr [esi + 04Ch]
mov word ptr [esi + 0C38h], dx
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
push edi
mov ecx, eax
mov dword ptr [edi], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop ebp
loc_50bd13:
pop edi
mov byte ptr [esi + 038h], bl
mov byte ptr [esi + 039h], bl
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
