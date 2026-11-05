.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aOnlyCompressionMetho:byte
extern sub_7d3510:near
public sub_7d11a0
public loc_7d11bd
.text segment byte public use32 'CODE'
sub_7d11a0:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
cmp edi, 8
je short loc_7d11bd
push offset aOnlyCompressionMetho
push esi
call near ptr sub_7d3510
add esp, 8
loc_7d11bd:
mov eax, dword ptr [esi + 06Ch]
mov dword ptr [esi + 0B8h], edi
or al, 010h
pop edi
mov dword ptr [esi + 06Ch], eax
pop esi
ret
db 090h,090h
.text ends
end
