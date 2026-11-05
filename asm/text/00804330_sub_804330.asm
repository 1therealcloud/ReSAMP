.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwRasterSubRaster:near
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
public sub_804330
public loc_8043c2
public loc_8043da
public loc_8043e3
.text segment byte public use32 'CODE'
sub_804330:
sub esp, 010h
push esi
push edi
push 0
push 0
push 0
push 0
call near ptr _Z14RwRasterCreateiiii
mov edi, eax
add esp, 010h
test edi, edi
je near ptr loc_8043e3
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 020h]
lea edx, [esp + 8]
mov dword ptr [esp + 0Ch], ecx
push edx
push eax
push edi
mov dword ptr [esp + 01Ch], 1
mov dword ptr [esp + 020h], 1
call near ptr _RwRasterSubRaster
add esp, 0Ch
test eax, eax
je short loc_8043da
push 020h
push 1
push 1
call near ptr _Z13RwImageCreateiii
mov esi, eax
add esp, 0Ch
test esi, esi
je short loc_8043da
push ebp
mov ebp, dword ptr [esp + 020h]
mov dword ptr [esi + 014h], ebp
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push edi
push esi
call dword ptr [ecx + 060h]
add esp, 0Ch
test eax, eax
je short loc_8043c2
test byte ptr [edi + 022h], 1
je short loc_8043c2
mov eax, dword ptr [esi]
or al, 2
mov dword ptr [esi], eax
loc_8043c2:
push esi
call near ptr _Z14RwImageDestroyP7RwImage
push edi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 8
mov eax, ebp
pop ebp
pop edi
pop esi
add esp, 010h
ret
loc_8043da:
push edi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_8043e3:
pop edi
xor eax, eax
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
