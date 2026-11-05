.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN4CHud19m_Wants_To_Draw_HudE:byte
extern a02d02d:byte
extern aD:byte
extern aDD_0:byte
extern sprintf:near
public _ZN14COnscreenTimer17ProcessForDisplayEv
public loc_44cc89
public loc_44cca0
public loc_44ccce
public loc_44ccf1
public loc_44cd00
public loc_44cd0b
public loc_44cd1f
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer17ProcessForDisplayEv:
push ecx
mov al, byte ptr ds:[_ZN4CHud19m_Wants_To_Draw_HudE]
test al, al
push edi
mov edi, ecx
je near ptr loc_44cd1f
mov byte ptr [edi + 0150h], 0
mov eax, dword ptr [edi]
test eax, eax
mov byte ptr [edi + 038h], 0
jbe short loc_44cc89
mov ecx, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
mov eax, 010624DD3h
imul ecx
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, edx
cdq
mov ecx, 03Ch
idiv ecx
mov ecx, 064h
push edx
cdq
idiv ecx
push edx
lea edx, [edi + 0Eh]
push offset a02d02d
push edx
call near ptr sprintf
mov byte ptr [edi + 038h], 1
add esp, 010h
mov byte ptr [edi + 0150h], 1
loc_44cc89:
push ebx
push ebp
lea ebp, [edi + 040h]
mov dword ptr [esp + 0Ch], 4
mov ebx, dword ptr [esp + 0Ch]
push esi
lea esi, [ebp + 014h]
mov edi, edi
loc_44cca0:
mov eax, dword ptr [ebp]
test eax, eax
mov byte ptr [esi + 02Ah], 0
jbe short loc_44cd0b
mov eax, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
mov cx, word ptr [esi - 2]
xor edx, edx
test eax, eax
setl dl
dec edx
and edx, eax
cmp cx, 2
jne short loc_44ccce
mov eax, dword ptr [esi - 010h]
mov ebx, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
loc_44ccce:
movzx eax, cx
test eax, eax
jl short loc_44cd00
cmp eax, 1
jle short loc_44ccf1
cmp eax, 2
jne short loc_44cd00
push ebx
push edx
push offset aDD_0
push esi
call near ptr sprintf
add esp, 010h
jmp short loc_44cd00
loc_44ccf1:
push edx
push offset aD
push esi
call near ptr sprintf
add esp, 0Ch
loc_44cd00:
mov byte ptr [esi + 02Ah], 1
mov byte ptr [edi + 0150h], 1
loc_44cd0b:
mov eax, dword ptr [esp + 010h]
add ebp, 044h
add esi, 044h
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_44cca0
pop esi
pop ebp
pop ebx
loc_44cd1f:
pop edi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
