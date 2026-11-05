.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts19NumberOfUsedObjectsE:byte
extern unk_a44b88:byte
extern unk_a49963:byte
extern unk_a49968:byte
public _ZN11CTheScripts25ReadObjectNamesFromScriptEv
public loc_48674f
public loc_486757
public loc_48676f
.text segment byte public use32 'CODE'
_ZN11CTheScripts25ReadObjectNamesFromScriptEv:
mov ecx, dword ptr ds:[unk_a49963]
mov ax, word ptr [ecx + unk_a49968]
lea ecx, [ecx + unk_a49968]
add ecx, 4
test ax, ax
mov word ptr ds:[_ZN11CTheScripts19NumberOfUsedObjectsE], ax
jbe short loc_48676f
push ebx
push esi
push edi
mov edi, offset unk_a44b88
movzx ebx, ax
lea esp, [esp]
loc_48674f:
lea eax, [edi - 018h]
mov esi, 018h
loc_486757:
mov dl, byte ptr [ecx]
inc ecx
mov byte ptr [eax], dl
inc eax
dec esi
jne short loc_486757
mov dword ptr [edi], 0
add edi, 01Ch
dec ebx
jne short loc_48674f
pop edi
pop esi
pop ebx
loc_48676f:
ret
db 0EEh,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
