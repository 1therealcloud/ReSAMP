.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859d9c:byte
public _ZN17CScriptsForBrains4InitEv
public loc_46a8d0
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains4InitEv:
push esi
lea eax, [ecx + 0Eh]
or ecx, 0FFFFFFFFh
push edi
mov edx, 046h
xor esi, esi
nop
loc_46a8d0:
mov edi, dword ptr ds:[unk_859d9c]
mov word ptr [eax - 0Eh], cx
mov word ptr [eax - 2], si
mov word ptr [eax], si
mov dword ptr [eax + 2], esi
mov byte ptr [eax - 0Ch], cl
mov byte ptr [eax - 0Bh], cl
mov byte ptr [eax - 0Ah], 1
mov dword ptr [eax - 6], edi
add eax, 014h
dec edx
jne short loc_46a8d0
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
