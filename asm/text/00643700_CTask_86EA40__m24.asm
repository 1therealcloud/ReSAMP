.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_64EEC0:near
extern dummy_64EEE0:near
extern sub_63d240:near
extern sub_63d610:near
public CTask_86EA40__m24
public loc_643743
.text segment byte public use32 'CODE'
CTask_86EA40__m24:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
mov edi, dword ptr [esp + 0Ch]
je short loc_643743
push eax
call near ptr dummy_64EEC0
add esp, 4
test al, al
je short loc_643743
push edi
call near ptr dummy_64EEE0
add esp, 4
test al, al
je short loc_643743
push edi
mov ecx, esi
call near ptr sub_63d610
push edi
push 0328h
mov ecx, esi
call near ptr sub_63d240
pop edi
pop esi
ret 4
loc_643743:
push edi
push 0C8h
mov ecx, esi
call near ptr sub_63d240
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
