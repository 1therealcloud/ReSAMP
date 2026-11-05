.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVehicleAudioEntity__ProcessHorn:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_4f61e0:near
extern sub_4f62a0:near
public _ZN21CAEVehicleAudioEntity28ProcessVehicleSirenAlarmHornER14cVehicleParams
public loc_50032f
public loc_500347
public loc_500354
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity28ProcessVehicleSirenAlarmHornER14cVehicleParams:
sub esp, 0Ch
push esi
push edi
mov edi, dword ptr [esp + 018h]
push edi
mov esi, ecx
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, esi
mov byte ptr [esp + 014h], 0
mov byte ptr [esp + 018h], 0
mov byte ptr [esp + 01Ch], 0
call near ptr sub_4f62a0
mov al, byte ptr [esp + 0Ch]
test al, al
jne short loc_500354
mov eax, dword ptr [edi + 010h]
mov cx, word ptr [eax + 045Ch]
test cx, cx
je short loc_500347
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je short loc_500347
mov dl, byte ptr [eax + 036h]
and dl, 0F8h
cmp dl, 028h
je short loc_500347
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [eax + 0514h]
jbe short loc_50032f
lea edx, [ecx + 02EEh]
mov dword ptr [eax + 0514h], edx
loc_50032f:
mov eax, dword ptr [edi + 010h]
mov edx, dword ptr [eax + 0514h]
add ecx, 0177h
cmp edx, ecx
setb byte ptr [esp + 8]
jmp short loc_500354
loc_500347:
push edi
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr sub_4f61e0
loc_500354:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push edi
push edx
push eax
push ecx
mov ecx, esi
call near ptr CVehicleAudioEntity__ProcessHorn
mov dl, byte ptr [esp + 8]
mov al, byte ptr [esp + 0Ch]
mov cl, byte ptr [esp + 010h]
pop edi
mov byte ptr [esi + 0BEh], dl
mov byte ptr [esi + 0BFh], al
mov byte ptr [esi + 0C0h], cl
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
