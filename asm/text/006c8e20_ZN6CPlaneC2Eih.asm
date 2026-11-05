.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14GetFirstObjectP7RwFrame:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobileC2Eihh:near
extern _ZN14CBouncingPanel8SetPanelEssf:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern _ZTV6CPlane:byte
extern _eh_handler_6c8e20:near
extern unk_8d33c4:byte
public _ZN6CPlaneC2Eih
public loc_6c8efe
public loc_6c8f96
public loc_6c8fcb
public loc_6c8ffa
public loc_6c9053
public loc_6c907b
public loc_6c9081
public loc_6c9090
public loc_6c9120
.text segment byte public use32 'CODE'
_ZN6CPlaneC2Eih:
push -1
push offset _eh_handler_6c8e20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
mov eax, dword ptr [esp + 030h]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 038h]
push 1
push eax
mov esi, ecx
push edi
mov dword ptr [esp + 018h], esi
call near ptr _ZN11CAutomobileC2Eihh
xor ebx, ebx
cmp word ptr [esi + 022h], 021Bh
mov dword ptr [esi], offset _ZTV6CPlane
mov ecx, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 030h], ebx
mov dword ptr [esp + 03Ch], ecx
mov dword ptr [esi + 0594h], 4
mov dword ptr [esi + 0988h], ebx
mov dword ptr [esi + 098Ch], ebx
mov dword ptr [esi + 0990h], ebx
mov dword ptr [esi + 0994h], ebx
mov dword ptr [esi + 0998h], 03F800000h
mov dword ptr [esi + 09C4h], ebx
mov dword ptr [esi + 09C8h], ebx
mov dword ptr [esi + 09CCh], ebx
mov dword ptr [esi + 09A0h], ebx
mov dword ptr [esi + 09A4h], ebx
mov dword ptr [esi + 09B4h], ebx
mov dword ptr [esi + 09B8h], ebx
mov dword ptr [esi + 09A8h], 041700000h
mov dword ptr [esi + 09ACh], 041C80000h
mov dword ptr [esi + 09B0h], 041A00000h
mov dword ptr [esi + 09BCh], ebx
mov dword ptr [esi + 09C0h], ebx
mov dword ptr [esi + 099Ch], ebx
je short loc_6c8efe
or dword ptr [esi + 040h], 01000000h
loc_6c8efe:
mov dl, byte ptr [esi + 042Ch]
mov cl, byte ptr [esi + 0429h]
or dl, 040h
or cl, 4
cmp edi, 0208h
mov word ptr [esi + 04A6h], 0FFh
mov byte ptr [esi + 042Ch], dl
mov byte ptr [esi + 0429h], cl
je near ptr loc_6c9053
cmp edi, 01DCh
je near ptr loc_6c9053
cmp edi, 0200h
je near ptr loc_6c9053
cmp edi, 0207h
jne short loc_6c8f96
push ebx
push 2
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov dword ptr [esi + 05E8h], 0C016CBE4h
mov dword ptr [esi + 05ECh], ebx
mov byte ptr [esi + 05F2h], 1
mov word ptr [esi + 05F0h], 012h
mov edx, dword ptr [esi + 065Ch]
push edx
call near ptr _Z14GetFirstObjectP7RwFrame
add esp, 4
mov byte ptr [eax + 2], bl
jmp near ptr loc_6c9081
loc_6c8f96:
cmp edi, 0229h
jne short loc_6c8fcb
push ebx
push 2
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov dword ptr [esi + 05E8h], 0BFA0D97Ch
mov byte ptr [esi + 05F2h], 2
mov word ptr [esi + 05F0h], 014h
jmp near ptr loc_6c907b
loc_6c8fcb:
cmp edi, 021Bh
jne short loc_6c8ffa
cmp word ptr [esi + 06ACh], -1
lea ecx, [esi + 06ACh]
jne near ptr loc_6c9081
push 0BE800000h
push 1
push 015h
call near ptr _ZN14CBouncingPanel8SetPanelEssf
jmp near ptr loc_6c9081
loc_6c8ffa:
cmp edi, 0201h
jne short loc_6c9081
push ebx
push 2
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov dword ptr [esi + 05E8h], 03FF1463Bh
mov dword ptr [esi + 05ECh], ebx
mov byte ptr [esi + 05F2h], 1
mov word ptr [esi + 05F0h], 013h
mov eax, dword ptr [esi + 0664h]
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
mov byte ptr [eax + 2], bl
mov ecx, dword ptr [esi + 0658h]
push ecx
call near ptr _Z14GetFirstObjectP7RwFrame
add esp, 8
mov byte ptr [eax + 2], bl
jmp short loc_6c9081
loc_6c9053:
push ebx
push 2
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov dword ptr [esi + 05E8h], 03FF1463Bh
mov byte ptr [esi + 05F2h], 1
mov word ptr [esi + 05F0h], 013h
loc_6c907b:
mov dword ptr [esi + 05ECh], ebx
loc_6c9081:
push ebp
xor edi, edi
lea ebp, [esi + 0838h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6c9090:
mov ecx, dword ptr [esp + 040h]
push ebx
lea edx, [esp + 018h]
push edx
push edi
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov ecx, dword ptr [esp + 040h]
push 1
lea eax, [esp + 024h]
push eax
push edi
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
fld dword ptr [ebp]
fsub dword ptr [esp + 01Ch]
inc edi
add ebp, 4
cmp edi, 4
fadd dword ptr [esp + 028h]
fstp dword ptr [ebp - 4]
jl short loc_6c9090
xor ecx, ecx
mov dword ptr [esi + 09D0h], ebx
mov dword ptr [esi + 09D4h], ebx
mov byte ptr [esi + 09D8h], 010h
mov dword ptr [esi + 09DCh], ebx
mov dword ptr [esi + 09E0h], ebx
mov dword ptr [esi + 09E8h], ecx
mov dword ptr [esi + 09ECh], ecx
mov dword ptr [esi + 09F0h], ecx
mov dword ptr [esi + 09F4h], ecx
cmp word ptr [esi + 022h], 0208h
mov dword ptr [esi + 09F8h], ebx
pop ebp
mov eax, esi
jne short loc_6c9120
mov dx, word ptr ds:[unk_8d33c4]
mov word ptr [esi + 086Ch], dx
loc_6c9120:
mov ecx, dword ptr [esp + 028h]
mov byte ptr [esi + 0A00h], bl
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 028h
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
