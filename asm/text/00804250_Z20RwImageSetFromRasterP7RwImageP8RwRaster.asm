.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z20RwImageSetFromRasterP7RwImageP8RwRaster
public loc_804279
public loc_80427e
.text segment byte public use32 'CODE'
_Z20RwImageSetFromRasterP7RwImageP8RwRaster:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
push 0
push edi
push esi
call dword ptr [eax + 060h]
add esp, 0Ch
test eax, eax
je short loc_80427e
test byte ptr [edi + 022h], 1
je short loc_804279
mov eax, dword ptr [esi]
or al, 2
mov dword ptr [esi], eax
loc_804279:
mov eax, esi
pop edi
pop esi
ret
loc_80427e:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
