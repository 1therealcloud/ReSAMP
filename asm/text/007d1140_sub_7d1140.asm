.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCompressionWindowIsB:byte
extern aOnlyCompressionWin_0:byte
extern aOnlyCompressionWindo:byte
extern sub_7d3510:near
public sub_7d1140
public loc_7d1156
public loc_7d1160
public loc_7d116c
public loc_7d1181
.text segment byte public use32 'CODE'
sub_7d1140:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
cmp esi, 0Fh
jle short loc_7d1156
push offset aOnlyCompressionWindo
jmp short loc_7d1160
loc_7d1156:
cmp esi, 8
jge short loc_7d116c
push offset aOnlyCompressionWin_0
loc_7d1160:
push edi
call near ptr sub_7d3510
add esp, 8
cmp esi, 8
loc_7d116c:
jne short loc_7d1181
push offset aCompressionWindowIsB
push edi
call near ptr sub_7d3510
add esp, 8
mov esi, 9
loc_7d1181:
mov eax, dword ptr [edi + 06Ch]
mov dword ptr [edi + 0BCh], esi
or al, 8
mov dword ptr [edi + 06Ch], eax
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
