.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV20CTaskComplexCarDrive:byte
extern _eh_handler_63ca40:near
public _ZN20CTaskComplexCarDriveD2Ev
public loc_63ca9b
public loc_63caa7
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCarDriveD2Ev:
push -1
push offset _eh_handler_63ca40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV20CTaskComplexCarDrive
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_63caa7
mov dl, byte ptr [esi + 020h]
test dl, dl
je short loc_63ca9b
mov dl, byte ptr [esi + 01Dh]
mov byte ptr [ecx + 03B9h], dl
mov ecx, dword ptr [eax]
mov dl, byte ptr [esi + 01Eh]
mov byte ptr [ecx + 03BAh], dl
mov ecx, dword ptr [eax]
mov dl, byte ptr [esi + 01Fh]
mov byte ptr [ecx + 03D0h], dl
loc_63ca9b:
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_63caa7
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63caa7:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
