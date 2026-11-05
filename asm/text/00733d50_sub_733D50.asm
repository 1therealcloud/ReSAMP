.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins12RenderAtomicEPvf:near
extern _ZN18CVisibilityPlugins21m_alphaBoatAtomicListE:byte
extern _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_:near
public _sub_733D50
.text segment byte public use32 'CODE'
_sub_733D50:
sub esp, 0Ch
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
db 08Dh,054h,024h,00h ; lea edx, [esp]
mov dword ptr [esp + 8], ecx
push edx
mov ecx, offset _ZN18CVisibilityPlugins21m_alphaBoatAtomicListE
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 8], offset _ZN18CVisibilityPlugins12RenderAtomicEPvf
call near ptr _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_
test eax, eax
setne al
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
