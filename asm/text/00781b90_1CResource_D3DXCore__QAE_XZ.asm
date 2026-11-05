.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DeleteObject@4:byte
public ??1CResource@D3DXCore@@QAE@XZ
public loc_781b9d
.text segment byte public use32 'CODE'
??1CResource@D3DXCore@@QAE@XZ:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_781b9d
push eax
call dword ptr ds:[__imp__DeleteObject@4]
loc_781b9d:
ret
.text ends
end
