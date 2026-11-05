.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_780bbb:near
public sub_780caf
public loc_780cdc
.text segment byte public use32 'CODE'
sub_780caf:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov dword ptr [esi + 8], eax
add eax, 010h
push eax
call near ptr sub_780bbb
test eax, eax
jl short loc_780cdc
mov dl, byte ptr [esi + 0Ch]
and dl, 0Fh
mov cl, 010h
sub cl, dl
movzx edx, cl
add dword ptr [esi + 0Ch], edx
mov esi, dword ptr [esi + 0Ch]
mov byte ptr [esi - 1], cl
loc_780cdc:
pop esi
ret 4
.text ends
end
