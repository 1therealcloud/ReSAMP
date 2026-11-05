.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _MatFXGetData
public loc_811169
public loc_81118d
.text segment byte public use32 'CODE'
_MatFXGetData:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
push ebx
xor bl, bl
mov edx, dword ptr [ecx + eax*1]
push esi
mov esi, dword ptr [esp + 010h]
mov byte ptr [esp + 0Ch], bl
loc_811169:
mov ecx, dword ptr [esp + 0Ch]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_81118d
inc bl
cmp bl, 2
mov byte ptr [esp + 0Ch], bl
jb short loc_811169
pop esi
xor eax, eax
pop ebx
ret
loc_81118d:
and ecx, 0FFh
pop esi
pop ebx
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
ret
db 090h,090h,090h,090h
.text ends
end
