.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern __imp__ClientToScreen@8:byte
extern __imp__SetCursorPos@8:byte
extern unk_c17054:byte
public _Z13psMouseSetPosP5RwV2d
.text segment byte public use32 'CODE'
_Z13psMouseSetPosP5RwV2d:
sub esp, 010h
push esi
mov esi, dword ptr [esp + 018h]
fld dword ptr [esi]
call near ptr __ftol2
fld dword ptr [esi + 4]
mov dword ptr [esp + 4], eax
call near ptr __ftol2
mov ecx, dword ptr ds:[unk_c17054]
mov dword ptr [esp + 8], eax
mov edx, dword ptr [ecx]
lea eax, [esp + 4]
push eax
push edx
call dword ptr ds:[__imp__ClientToScreen@8]
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push ecx
call dword ptr ds:[__imp__SetCursorPos@8]
fld dword ptr [esi]
call near ptr __ftol2
fld dword ptr [esi + 4]
mov dword ptr [esp + 0Ch], eax
call near ptr __ftol2
fild dword ptr [esp + 0Ch]
mov edx, dword ptr ds:[unk_c17054]
mov dword ptr [esp + 010h], eax
fstp dword ptr [edx + 0Ch]
mov eax, dword ptr ds:[unk_c17054]
fild dword ptr [esp + 010h]
pop esi
fstp dword ptr [eax + 010h]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
