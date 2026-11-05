.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad14GetCarGunFiredEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle20FireFixedMachineGunsEv:near
extern unk_b6f081:byte
extern unk_b6f1c4:byte
public _ZN8CVehicle18DoFixedMachineGunsEv
public loc_73f440
public loc_73f45e
public loc_73f47a
.text segment byte public use32 'CODE'
_ZN8CVehicle18DoFixedMachineGunsEv:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
push esi
mov esi, ecx
cmp dword ptr [eax + unk_b6f1c4], 3
jne short loc_73f47a
push 0
call near ptr _ZN4CPad6GetPadEi
mov edx, dword ptr [esi + 0460h]
add esp, 4
test edx, edx
je short loc_73f440
cmp dword ptr [edx + 0598h], 1
jne short loc_73f440
push 1
call near ptr _ZN4CPad6GetPadEi
add esp, 4
loc_73f440:
mov ecx, eax
call near ptr _ZN4CPad14GetCarGunFiredEv
test ax, ax
je short loc_73f45e
mov al, byte ptr [esi + 042Ah]
test al, al
js short loc_73f45e
mov ecx, esi
pop esi
jmp near ptr _ZN8CVehicle20FireFixedMachineGunsEv
loc_73f45e:
mov ecx, dword ptr [esi + 04D4h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 0578h
cmp eax, ecx
jbe short loc_73f47a
mov byte ptr [esi + 04ABh], 014h
loc_73f47a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
