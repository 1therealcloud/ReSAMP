.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern sub_810040:near
extern unk_c9bc58:byte
public _RwResourcesFreeResEntry
public loc_807df2
public loc_807dff
public loc_807e34
.text segment byte public use32 'CODE'
_RwResourcesFreeResEntry:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_807df2
push esi
call eax
add esp, 4
loc_807df2:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_807dff
mov dword ptr [eax], 0
loc_807dff:
mov eax, dword ptr [esi]
test eax, eax
je short loc_807e34
mov ecx, dword ptr [esi + 4]
push esi
mov dword ptr [ecx], eax
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [esi + 8]
sub dword ptr [eax + ecx*1 + 4], edx
call near ptr sub_810040
add esp, 4
mov eax, 1
pop esi
ret
loc_807e34:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
add esp, 4
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
