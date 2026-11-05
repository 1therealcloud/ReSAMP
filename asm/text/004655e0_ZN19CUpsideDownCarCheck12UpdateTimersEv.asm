.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
public _ZN19CUpsideDownCarCheck12UpdateTimersEv
public loc_465610
public loc_465648
public loc_46564a
public loc_465662
public loc_465669
public loc_46566f
.text segment byte public use32 'CODE'
_ZN19CUpsideDownCarCheck12UpdateTimersEv:
push ecx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ebx
fmul dword ptr ds:[unk_858b38]
push ebp
push esi
push edi
fmul dword ptr ds:[unk_858c4c]
mov ebx, ecx
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
lea esi, [ebx + 4]
mov ebp, 6
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_465610:
mov ecx, dword ptr [esi - 4]
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [edi + eax*1], cl
jne short loc_465662
mov edx, dword ptr [edx]
imul eax, eax, 0A18h
add eax, edx
test eax, eax
je short loc_465662
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + edi*1], cl
jne short loc_465648
imul eax, eax, 0A18h
add eax, edx
jmp short loc_46564a
loc_465648:
xor eax, eax
loc_46564a:
push eax
mov ecx, ebx
call near ptr _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle
test al, al
je short loc_465669
mov ecx, dword ptr [esi]
mov eax, dword ptr [esp + 010h]
add ecx, eax
mov dword ptr [esi], ecx
jmp short loc_46566f
loc_465662:
mov dword ptr [esi - 4], 0FFFFFFFFh
loc_465669:
mov dword ptr [esi], 0
loc_46566f:
add esi, 8
dec ebp
jne short loc_465610
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
