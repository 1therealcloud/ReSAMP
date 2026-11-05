.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CScriptsForBrains36StartOrRequestNewStreamedScriptBrainEhP7CEntityah:near
extern __ftol2:near
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
public _ZN17CScriptsForBrains27CheckIfNewEntityNeedsScriptEP7CEntityaP13CPedGenerator
public loc_46ff5f
public loc_46ff6b
public loc_46ff70
public loc_46ffd0
public loc_46ffdf
public loc_46ffe0
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains27CheckIfNewEntityNeedsScriptEP7CEntityaP13CPedGenerator:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 014h]
push edi
mov edi, ecx
xor cl, cl
test bl, bl
mov byte ptr [esp + 010h], cl
mov byte ptr [esp + 0Fh], cl
jne short loc_46ff5f
mov eax, dword ptr [ebp + 0474h]
test eax, 0800000h
jne near ptr loc_46ffe0
test eax, 01000000h
je short loc_46ff6b
pop edi
pop ebp
pop ebx
add esp, 8
ret 0Ch
loc_46ff5f:
test dword ptr [ebp + 0140h], 0300000h
jne short loc_46ffe0
loc_46ff6b:
push esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_46ff70:
mov al, byte ptr [esp + 013h]
test al, al
jne short loc_46ffdf
movzx eax, cl
lea eax, [eax + eax*4]
lea esi, [edi + eax*4]
cmp byte ptr [esi + 2], bl
jne short loc_46ffd0
mov cx, word ptr [esi + 0Ch]
cmp cx, word ptr [ebp + 022h]
jne short loc_46ffd0
call near ptr _rand
movzx esi, word ptr [esi + 0Eh]
and eax, 0FFFFh
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, esi
jge short loc_46ffd0
mov edx, dword ptr [esp + 014h]
push 1
push ebx
push ebp
push edx
mov ecx, edi
mov byte ptr [esp + 023h], 1
call near ptr _ZN17CScriptsForBrains36StartOrRequestNewStreamedScriptBrainEhP7CEntityah
loc_46ffd0:
mov cl, byte ptr [esp + 014h]
inc cl
cmp cl, 046h
mov byte ptr [esp + 014h], cl
jb short loc_46ff70
loc_46ffdf:
pop esi
loc_46ffe0:
pop edi
pop ebp
pop ebx
add esp, 8
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
