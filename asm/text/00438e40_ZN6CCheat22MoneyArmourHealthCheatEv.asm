.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CCheat11HealthCheatEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern unk_b7ce50:byte
extern unk_b7cee8:byte
public _ZN6CCheat22MoneyArmourHealthCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat22MoneyArmourHealthCheatEv:
push ecx
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce50]
lea eax, [eax + unk_b7ce50]
add ecx, 03D090h
mov dword ptr [eax], ecx
movzx eax, byte ptr ds:[unk_b7cee8]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
push -1
fild dword ptr [esp + 4]
fstp dword ptr [esp + 4]
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 0548h], ecx
add esp, 8
jmp near ptr _ZN6CCheat11HealthCheatEv
db 090h,090h
.text ends
end
