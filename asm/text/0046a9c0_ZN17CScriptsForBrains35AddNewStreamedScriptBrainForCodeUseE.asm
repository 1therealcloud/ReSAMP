.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859d9c:byte
public _ZN17CScriptsForBrains35AddNewStreamedScriptBrainForCodeUseEsPca
public loc_46a9c5
public loc_46a9da
public loc_46a9dc
public loc_46a9e5
public loc_46aa07
public loc_46aa2a
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains35AddNewStreamedScriptBrainForCodeUseEsPca:
push ebx
xor bl, bl
xor dl, dl
loc_46a9c5:
test bl, bl
jne short loc_46a9e5
movzx eax, dl
lea eax, [eax + eax*4]
cmp word ptr [ecx + eax*4], -1
jne short loc_46a9da
mov bl, 1
jmp short loc_46a9dc
loc_46a9da:
inc dl
loc_46a9dc:
cmp dl, 046h
jb short loc_46a9c5
test bl, bl
je short loc_46aa2a
loc_46a9e5:
movzx eax, dl
lea edx, [eax + eax*4]
push esi
lea esi, [ecx + edx*4]
mov dx, word ptr [esp + 0Ch]
lea eax, [eax + eax*4]
mov word ptr [esi], dx
mov edx, dword ptr [esp + 010h]
shl eax, 2
sub eax, edx
lea ecx, [ecx + eax*1 + 0Ch]
loc_46aa07:
mov al, byte ptr [edx]
mov byte ptr [edx + ecx*1], al
inc edx
test al, al
jne short loc_46aa07
mov cl, byte ptr [esp + 014h]
mov edx, dword ptr ds:[unk_859d9c]
mov byte ptr [esi + 2], cl
mov byte ptr [esi + 3], 0FFh
mov byte ptr [esi + 4], 1
mov dword ptr [esi + 8], edx
pop esi
loc_46aa2a:
pop ebx
ret 0Ch
db 090h,090h
.text ends
end
