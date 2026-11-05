.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern sub_827adf:near
public sub_821748
public loc_82176a
public loc_821777
public loc_821780
public loc_82178c
.text segment byte public use32 'CODE'
sub_821748:
push esi
call near ptr __getptd
mov esi, dword ptr [esp + 8]
cmp esi, dword ptr [eax + 084h]
jne short loc_82176a
call near ptr __getptd
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 084h], ecx
pop esi
ret
loc_82176a:
call near ptr __getptd
mov eax, dword ptr [eax + 084h]
jmp short loc_821780
loc_821777:
mov ecx, dword ptr [eax + 4]
cmp esi, ecx
je short loc_82178c
mov eax, ecx
loc_821780:
cmp dword ptr [eax + 4], 0
jne short loc_821777
pop esi
jmp near ptr sub_827adf
loc_82178c:
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ecx
pop esi
ret
.text ends
end
