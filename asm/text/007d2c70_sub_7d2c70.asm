.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aTooManyBytesForPngSi:byte
extern sub_7d34f0:near
public sub_7d2c70
public loc_7d2c8d
.text segment byte public use32 'CODE'
sub_7d2c70:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
cmp esi, 8
jle short loc_7d2c8d
push offset aTooManyBytesForPngSi
push edi
call near ptr sub_7d34f0
add esp, 8
loc_7d2c8d:
test esi, esi
setl al
dec al
and eax, esi
mov byte ptr [edi + 012Ch], al
pop edi
pop esi
ret
db 090h
.text ends
end
